From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Sun, 04 May 2025 20:02:14 +0000
Message-ID: <394116.c2849392229@nixpkgs.nixlore.dev>
In-Reply-To: <394116@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#issuecomment-2849392229
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the wait @imincik , I had this on the backburner while dealing with exams.

It was an issue with the dependencies not being fully reproducible downloads because I missed some ephemeral files - this has been fixed now and tested properly with a couple of clean builds.
