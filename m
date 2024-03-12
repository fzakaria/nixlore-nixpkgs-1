From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {qalculate-{qt,gtk},libqalculate}: 4.9.0 -> 5.0.0
Date: Tue, 12 Mar 2024 08:03:15 +0000
Message-ID: <295063.c1990989755@nixpkgs.nixlore.dev>
In-Reply-To: <295063@nixpkgs.nixlore.dev>
References: <295063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295063#issuecomment-1990989755
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm wierd why @r-ryantm failed to build `labplot` and `cantor` successfully with the update. https://r.ryantm.com/log/libqalculate/2024-03-11.log is not showing such attempt.. Also locally, both packages build fine, but ofborg fails to build them. I wonder what is the cause... cc @hqurve Maybe a parallelization issue perhaps
