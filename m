From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.95.1 -> 1.97.0
Date: Wed, 29 Nov 2023 15:50:59 +0000
Message-ID: <270701.c1832177691@nixpkgs.nixlore.dev>
In-Reply-To: <270701@nixpkgs.nixlore.dev>
References: <270701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270701#issuecomment-1832177691
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally managed to fix the certificate validation. Python requests just hates our openssl generated certificates for no reason, could be some missing x509 extension.
