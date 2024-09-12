From: "sedbytes" <sedbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: init at 2024.12.1
Date: Thu, 12 Sep 2024 07:10:20 +0000
Message-ID: <341253.c2345442528@nixpkgs.nixlore.dev>
In-Reply-To: <341253@nixpkgs.nixlore.dev>
References: <341253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341253#issuecomment-2345442528
X-GitHub-Login: sedbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we build from source like any other tauri app?

I did try using cargo tauri but it was failing due to a faulty package-lock.json + some protoc things. I feel we can either keep this open or revisit building from source later.
