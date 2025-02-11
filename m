From: "unexcellent" <unexcellent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: brave
Date: Tue, 11 Feb 2025 14:46:36 +0000
Message-ID: <381132.c2651036885@nixpkgs.nixlore.dev>
In-Reply-To: <381132@nixpkgs.nixlore.dev>
References: <381132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381132#issuecomment-2651036885
X-GitHub-Login: unexcellent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but `libaio` is not available for aarch64-darwin. So in my understanding the `brave` build should use an alternative dependency or drop support for aarch64-darwin.
