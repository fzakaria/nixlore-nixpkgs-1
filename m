From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: Add support for PIC image type
Date: Sun, 17 Dec 2023 15:33:05 +0000
Message-ID: <274151.c1859203365@nixpkgs.nixlore.dev>
In-Reply-To: <274151@nixpkgs.nixlore.dev>
References: <274151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274151#issuecomment-1859203365
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your feedback and context, @Ma27. I'm going to retract and close this PR as I agree with your point that only patches for _"security fixes or changes to make the software runnable under NixOS"_ should be applied.

Hopefully the maintainer of the upstream qrencode will take the time to review and include the [proposed patch to add pic image support](https://github.com/fukuchi/libqrencode/pull/208) at some point in the future and create another release.
