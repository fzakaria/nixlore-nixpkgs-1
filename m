From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Tue, 17 Jun 2025 04:03:56 +0000
Message-ID: <417331.c2978853225@nixpkgs.nixlore.dev>
In-Reply-To: <417331@nixpkgs.nixlore.dev>
References: <417331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417331#issuecomment-2978853225
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a few hours of debugging, I found the flaky test is `ops::ipc::impl_::tests::ipc_serialization`.
