From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdiskmark: 3.0.0 -> 3.1.4
Date: Fri, 16 Feb 2024 21:14:53 +0000
Message-ID: <288153.c1949344917@nixpkgs.nixlore.dev>
In-Reply-To: <288153@nixpkgs.nixlore.dev>
References: <288153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288153#issuecomment-1949344917
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes you need to add it to systemPackage for polkit rules to work. I tested it and it works fine :)
