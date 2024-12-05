From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: fix check phase for darwin 24.05 only
Date: Thu, 05 Dec 2024 16:09:30 +0000
Message-ID: <361072.c2520790433@nixpkgs.nixlore.dev>
In-Reply-To: <361072@nixpkgs.nixlore.dev>
References: <361072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361072#issuecomment-2520790433
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we only recurse sbclPackages on Linux? Rebuild count does not know about failed builds anyway (it's an evaluation check).
