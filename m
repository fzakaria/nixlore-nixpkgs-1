From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 22.1.0
Date: Sun, 29 Sep 2024 13:08:05 +0000
Message-ID: <345248.c2381351217@nixpkgs.nixlore.dev>
In-Reply-To: <345248@nixpkgs.nixlore.dev>
References: <345248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345248#issuecomment-2381351217
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on sandboxed darwin with:

```
       > fatal: unable to access 'https://github.com/gfx-rs/rspirv/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/gfx-rs/rspirv/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
       > fatal: unable to access 'https://github.com/gfx-rs/rspirv/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
```

See https://github.com/NixOS/nixpkgs/pull/343184#issuecomment-2378356658 - I think you need to add the `CoreServices` framework.
