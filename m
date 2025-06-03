From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Tue, 03 Jun 2025 03:36:38 +0000
Message-ID: <346413.c2933279704@nixpkgs.nixlore.dev>
In-Reply-To: <346413@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413#issuecomment-2933279704
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/410846 - I did not notice that this PR was open when I made the linked patch. I only grepped the sources. I was just checking now to see if the other patch was not causing any issues in the [merge pipeline](https://nixpk.gs/pr-tracker.html?pr=410846) and found this one. 

I did not add it as a service as I did not see the need. So it might still need that if your usecase warrants it. Also, please add yourself as a maintainer to the merged packages, so you can perform the auto-updates, if and when they occur.
