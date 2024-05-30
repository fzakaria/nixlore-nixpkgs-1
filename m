From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build OpenJDK with Clang (and for darwin)
Date: Thu, 30 May 2024 08:42:54 +0000
Message-ID: <313213.c2139055180@nixpkgs.nixlore.dev>
In-Reply-To: <313213@nixpkgs.nixlore.dev>
References: <313213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313213#issuecomment-2139055180
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! Commit 0073da380dbade9bb87cd2edff323db2ef04b1f7 makes OpenJDK 22 compilable with Clang on both x86 and AArch64.
I'm currently trying to enable tier 1 tests for the package. If those pass, then I'll try extending this work to older JDKs.

Let me know how it works for you! If you have a Darwin machine, that would be super good, as we can now add that system to the list of supported platforms, as well.
