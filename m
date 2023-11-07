From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-english-wordnet: init at 2022
Date: Tue, 07 Nov 2023 00:05:26 +0000
Message-ID: <265692.c1797059078@nixpkgs.nixlore.dev>
In-Reply-To: <265692@nixpkgs.nixlore.dev>
References: <265692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265692#issuecomment-1797059078
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a bug in the last commit (changing the file's name from `wn.xml.gz` to `oewn:{version}.xml.gz`) which resulted in a 0-sized file; now fixed.
