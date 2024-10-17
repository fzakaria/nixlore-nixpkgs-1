From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump fprintd-tod and libfprintd-tod
Date: Thu, 17 Oct 2024 06:59:12 +0000
Message-ID: <328139.c2418708453@nixpkgs.nixlore.dev>
In-Reply-To: <328139@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139#issuecomment-2418708453
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am on unstable, not sure if it is related, but on a Dell Latitude 7300 I am unable to build fprintd (not sure if it should be building at all? instead of pulling the binary) with the error:
> 
> ```
> 231/513 fprintd:daemon+fprintd+FPrintdVirtualDeviceEnrollTests / FPrintdVirtualDeviceEnrollTests.test_enroll_retry_center_finger                                                               TIMEOUT        30.03s   exit status 1
> ```
> 
> all other 512 tests succeed.
> 
> Edit: after running it 3 more times, the error disappeared.

This PR hasn't been merge yet, so it's unlikely related to your error if you're on unstable.
