From: "Seppel3210" <Seppel3210@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust std missing because of broken libunwind
Date: Wed, 04 Sep 2024 20:00:45 +0000
Message-ID: <339578.c2329867672@nixpkgs.nixlore.dev>
In-Reply-To: <339578@nixpkgs.nixlore.dev>
References: <339578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339578#issuecomment-2329867672
X-GitHub-Login: Seppel3210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, nix-collect-garbage + rebuilding fixed it. Now I feel a bit dumb :facepalm:
