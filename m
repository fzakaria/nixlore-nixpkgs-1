From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Branch `nixpkgs-25.05-darwin` use 25.11 version while build
Date: Thu, 22 May 2025 17:16:19 +0000
Message-ID: <409677.c2901996940@nixpkgs.nixlore.dev>
In-Reply-To: <409677@nixpkgs.nixlore.dev>
References: <409677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409677#issuecomment-2901996940
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the issue seems to be with your lockfile, for some reason it contains two "nixpkgs" inputs, and one of them is from the unstable channel.
