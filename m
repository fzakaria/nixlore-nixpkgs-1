From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/no-channel.yml: fix re-runs failing incorrectly
Date: Sun, 29 Dec 2024 16:20:56 +0000
Message-ID: <369170.c2564772545@nixpkgs.nixlore.dev>
In-Reply-To: <369170@nixpkgs.nixlore.dev>
References: <369170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369170#issuecomment-2564772545
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this is not enough, for some reason. I checked that it uses the updated workflow file, but the "base_ref" passed around must still be cached..
