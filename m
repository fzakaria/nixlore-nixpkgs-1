From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add serviceDefaults
Date: Sat, 07 Sep 2024 01:27:42 +0000
Message-ID: <340197.c2334987694@nixpkgs.nixlore.dev>
In-Reply-To: <340197@nixpkgs.nixlore.dev>
References: <340197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340197#issuecomment-2334987694
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron What do think about this change, does it fit the pam module? 

I can see there being an argument against it as it is adds some complexity to the module configuration (only if opted into, but still), and there are some definitely some questions about how to best document the behavior (what is the best default text for the service modules?)
