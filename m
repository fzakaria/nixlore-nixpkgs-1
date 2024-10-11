From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.11.0 -> 1.13.0
Date: Fri, 11 Oct 2024 08:40:56 +0000
Message-ID: <347761.r2362278478@nixpkgs.nixlore.dev>
In-Reply-To: <347761@nixpkgs.nixlore.dev>
References: <347761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347761#pullrequestreview-2362278478
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the review request, as I [no longer maintain](https://github.com/NixOS/nixpkgs/pull/342123) `bcachefs-tools` nor I daily drive a bcachefs system, I can not help with testing the update. 

But I can say this atleast if the automated testing passes, as I can see it definitely did, it's likely did not break anything. `encrypted` tests are usually the one to watch out for as well as LVM compatibility.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
