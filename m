From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: remove unused libsoup_2_4 dependency
Date: Wed, 16 Apr 2025 07:36:42 +0000
Message-ID: <399086.c2808675380@nixpkgs.nixlore.dev>
In-Reply-To: <399086@nixpkgs.nixlore.dev>
References: <399086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399086#issuecomment-2808675380
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s weird, it should be used according to my reading of the build system:

https://github.com/darktable-org/darktable/blob/ec3722fd2e679df4e592af862caaf3e8b5f5d225/src/CMakeLists.txt#L804
https://github.com/darktable-org/darktable/blob/release-5.0.1/DefineOptions.cmake#L3

Or at least `Map mode: disabled` should appear in the build output.
