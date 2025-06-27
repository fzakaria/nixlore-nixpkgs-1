From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.file: init at 0.16.0
Date: Fri, 27 Jun 2025 22:07:49 +0000
Message-ID: <420247.r2968035315@nixpkgs.nixlore.dev>
In-Reply-To: <420247@nixpkgs.nixlore.dev>
References: <420247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420247#pullrequestreview-2968035315
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds, tests, and seems to be able to identify itself. I'll call that a success :+1:

```ShellSession
$ file ./result/bin/nu_plugin_file | to json
{
  "description": "elf64 binary, x86_64",
  "format": "Executable",
  "magics": [
    {
      "offset": 0,
      "length": 4,
      "bytes": [
        127,
        69,
        76,
        70
      ]
    }
  ],
  "details": {
    "arch": "x86_64",
    "format": "elf64",
    "dependencies": [
      "libgcc_s.so.1",
      "libc.so.6"
    ]
  }
}
```

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
