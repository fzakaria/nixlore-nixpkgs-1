From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 20:42:34 +0000
Message-ID: <353880.c2458115379@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2458115379
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ideal solution is to do the exact opposite: users should have as little trouble as possible installing the packages they need, but Nixpkgs forces unfree and insecure packages to have gates, thus making a third-party repo with these warnings disabled an appealing option, despite the lower discoverability.

This doesn't make much sense to me. I value discoverability over ease of use. This ideal solution is just as subjectively ideal as the current implementation. We would also still need to do something in the third-party repo to ensure the user explicitly accepts the license, as the user needs to be aware of it before downloading the software.

> It could also be argued that Nixpkgs' discoverability isn't as good as it's claimed to be, considering this package was left alone for months before someone noticed that it contains Qt 4. There are plenty of packages in the tree that are just forgotten.

Several people already knew the package existed, but deemed it acceptable. I don't think it's an issues with discoverability in this case, rather with guideline clarity.
