From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi7: mark insecure due to CVE-2024-42025
Date: Sat, 07 Sep 2024 18:05:31 +0000
Message-ID: <340341.c2336341817@nixpkgs.nixlore.dev>
In-Reply-To: <340341@nixpkgs.nixlore.dev>
References: <340341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340341#issuecomment-2336341817
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if `Version 8.3.32 and earlier` doesn't mean `from version 8.0.0 up to 8.3.32`, but I think it makes sense to conservatively drop UniFi 7.
