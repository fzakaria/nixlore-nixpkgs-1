From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.smart-copy-paste-2: init at 0-unstable-2023-11-25
Date: Sat, 19 Oct 2024 18:59:51 +0000
Message-ID: <311388.c2424143710@nixpkgs.nixlore.dev>
In-Reply-To: <311388@nixpkgs.nixlore.dev>
References: <311388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311388#issuecomment-2424143710
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think adding it to buildInputs works. I think it is easiest to patch the source using `substituteInPlace`.
