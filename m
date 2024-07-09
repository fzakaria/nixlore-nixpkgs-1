From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.30.5 -> 1.31.0
Date: Tue, 09 Jul 2024 20:56:22 +0000
Message-ID: <325711.c2218716814@nixpkgs.nixlore.dev>
In-Reply-To: <325711@nixpkgs.nixlore.dev>
References: <325711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325711#issuecomment-2218716814
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails in this PR with this output:

```
Test "Check that backup exists" failed with error: "command `[ -f "/var/lib/vaultwarden/backups/rsa_key.pub.pem" ]` failed (exit code 1)"
```

Is it possible that this file doesn't exist anymore?
