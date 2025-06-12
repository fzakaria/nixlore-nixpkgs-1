From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.61.3 -> 15.66.5
Date: Thu, 12 Jun 2025 15:24:35 +0000
Message-ID: <416153.c2967287211@nixpkgs.nixlore.dev>
In-Reply-To: <416153@nixpkgs.nixlore.dev>
References: <416153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416153#issuecomment-2967287211
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it conforms to the rules. I also want to backport to 24.11 (though this is deprecated I believe its still in a support phase). The reason being that Teamviewer disallows connections if the package version is too out of date from latest.
