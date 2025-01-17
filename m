From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.19.2 -> 4.20.2
Date: Fri, 17 Jan 2025 02:02:34 +0000
Message-ID: <355382.c2597279566@nixpkgs.nixlore.dev>
In-Reply-To: <355382@nixpkgs.nixlore.dev>
References: <355382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355382#issuecomment-2597279566
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this locally when running the acme test:
```
vm-test-run-acme> webserver # [  282.556037] acme-nginx-http.example.test-start[4308]: 2025/01/17 01:59:34 [INFO] retry due to: acme: error: 400 :: POST :: https://acme.test/certZ/243491994b84767a :: urn:ietf:params:acme:error:badNonce :: JWS has an invalid anti-replay nonce: iF4p_50bm-DYYwT5Y9aW6A
```
