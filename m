From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-signing-helper: 1.6.0 -> 1.7.1
Date: Tue, 10 Jun 2025 17:38:55 +0000
Message-ID: <415198.c2960106211@nixpkgs.nixlore.dev>
In-Reply-To: <415198@nixpkgs.nixlore.dev>
References: <415198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415198#issuecomment-2960106211
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure on darwin:

```
       > # github.com/aws/rolesanywhere-credential-helper/aws_signing_helper
       > aws_signing_helper/cert_store_signer_darwin.go:261:18: could not determine what C.SecTrustCopyCertificateChain refers to
```
