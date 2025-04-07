From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libvlc (plugins.dat)
Date: Mon, 07 Apr 2025 15:44:26 +0000
Message-ID: <393651.c2783814790@nixpkgs.nixlore.dev>
In-Reply-To: <393651@nixpkgs.nixlore.dev>
References: <393651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393651#issuecomment-2783814790
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have found my issue now, the segmentation fault was not due to the sorting but due to a typo. I will try pushing the patch upstream when my account has been approved.

That's great! I was thinking maybe a link broke during the sorting since it was linked-list.  Glad you identified the error.

> I have registered on Gitlab and videolan. Waiting for the admin approval before I can open an issue.

No need for me to report the issue then since you will be pushing your solution when you account is approved.

Meanwhile, @alois31 will my temporary fix be use for the main time pending your account approval or should I close the pr. 

Thanks
