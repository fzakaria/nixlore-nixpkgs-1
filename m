From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: remove Exec=<absolute path> in desktop entries
Date: Wed, 17 Jul 2024 13:23:45 +0000
Message-ID: <308324.c2233317606@nixpkgs.nixlore.dev>
In-Reply-To: <308324@nixpkgs.nixlore.dev>
References: <308324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308324#issuecomment-2233317606
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another reason to not use absolute paths: security wrappers! If a program needs certain capabilities, then using an absolute path in `Exec` will mean that the security wrapper isn't run.
