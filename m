From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Wed, 01 Jan 2025 01:44:21 +0000
Message-ID: <369574.c2566796051@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-2566796051
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to move `gpu-screen-recorder{,-gtk}` first, not sure whether in another PR or this yet.

I don't see a any dependency on that.

You must init this in by-name by the way; it's policy now.
