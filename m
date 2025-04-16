From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpauth: drop unused libsoup dependency
Date: Wed, 16 Apr 2025 09:05:31 +0000
Message-ID: <399139.r2771754300@nixpkgs.nixlore.dev>
In-Reply-To: <399139@nixpkgs.nixlore.dev>
References: <399139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399139#pullrequestreview-2771754300
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks libsoup (3) it is only needed as transitive dependency of webkitgtk rust crate:

https://github.com/yuezk/GlobalProtect-openconnect/blob/dc9480fd712f8d0ad85ac4c725ce41c664977c84/Cargo.lock#L4214

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
