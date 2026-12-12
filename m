From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umockdev: enable structuredAttrs, modernize, fix shebang
Date: Sat, 12 Dec 2026 00:13:03 +0000
Message-ID: <600331.c7639700964@nixpkgs.nixlore.dev>
In-Reply-To: <600331@nixpkgs.nixlore.dev>
References: <600331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600331#issuecomment-7639700964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212001303.lqFXXAec-doCFSJMY1Hc6uxprVEMAVdNBNmO4JVRVyo@z>

With strictDeps already on, the bash shebang of `bin/umockdev-wrapper` isn't patched, since `patchShebangs` only searches host inputs. Could you add `bashNonInteractive` to `buildInputs` here?
