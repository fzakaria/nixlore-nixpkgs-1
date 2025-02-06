From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.171.6 -> 0.172.8
Date: Thu, 06 Feb 2025 08:09:47 +0000
Message-ID: <379683.c2639109228@nixpkgs.nixlore.dev>
In-Reply-To: <379683@nixpkgs.nixlore.dev>
References: <379683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379683#issuecomment-2639109228
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI,

```
preCheck = ''
    export HOME=$(mktemp -d);
'';
```

Can now be removed and replaced with the `writableTmpDirAsHomeHook`.
