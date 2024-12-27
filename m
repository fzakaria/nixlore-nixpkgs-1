From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raycast: add `archBuild`, refactor `passthru.updateScript`, 1.88.3 -> 1.88.4
Date: Fri, 27 Dec 2024 01:51:13 +0000
Message-ID: <368171.c2563227713@nixpkgs.nixlore.dev>
In-Reply-To: <368171@nixpkgs.nixlore.dev>
References: <368171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368171#issuecomment-2563227713
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbh im a bit reluctant on this pr
the universal build barely adds anything to arm/x86 machines after installation
making it architecture specific adds unnecessary complexity to both package definition and update script
