From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test failure: herbstluftwm
Date: Fri, 01 Dec 2023 12:00:14 +0000
Message-ID: <271275.c1836004260@nixpkgs.nixlore.dev>
In-Reply-To: <271275@nixpkgs.nixlore.dev>
References: <271275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271275#issuecomment-1836004260
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for reporting.
The culprit is #237364 (bisecting the issue confirms that), I'll look into it.
