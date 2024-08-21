From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nut: 2.8.0 -> 2.8.2
Date: Wed, 21 Aug 2024 09:27:45 +0000
Message-ID: <334807.r2250282808@nixpkgs.nixlore.dev>
In-Reply-To: <334807@nixpkgs.nixlore.dev>
References: <334807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334807#pullrequestreview-2250282808
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we can still build with `libgpiod_1`. https://github.com/JohnRTitor/nixpkgs/commit/24f7e2c63a6e9bfd7f0aaeb5647754a19618d4e2 (Didn't know about this PR before)

Changes mostly taken from https://github.com/NixOS/nixpkgs/issues/310868#issuecomment-2299424478
