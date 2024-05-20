From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: fix assertion to actually execute, by moving it outside of mkIf.
Date: Mon, 20 May 2024 00:02:00 +0000
Message-ID: <312210.c2119461109@nixpkgs.nixlore.dev>
In-Reply-To: <312210@nixpkgs.nixlore.dev>
References: <312210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312210#issuecomment-2119461109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code was before broken and didn't do what we expected it to do and we silently ignored peoples configs unlike what is written in the release notes.
