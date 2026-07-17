From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeufin: don't override patch phase
Date: Fri, 17 Jul 2026 14:21:45 +0000
Message-ID: <407028.c5004239445@nixpkgs.nixlore.dev>
In-Reply-To: <407028@nixpkgs.nixlore.dev>
References: <407028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407028#issuecomment-5004239445
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is the reason. Some anti-patterns have a tracking issue in nixpkgs, like #28910. Most have the ["sprintable" label](https://github.com/NixOS/nixpkgs/issues?q=sort%3Aupdated-desc+state%3Aopen+label%3A%223.skill%3A+sprintable%22+). Though I don't think there is a comprehensive list.. long-term most issues would be checked using https://github.com/NixOS/nixpkgs-vet, I guess.
