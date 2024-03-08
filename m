From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knock: init at 0.0.2
Date: Fri, 08 Mar 2024 08:07:24 +0000
Message-ID: <294140.r1924251746@nixpkgs.nixlore.dev>
In-Reply-To: <294140@nixpkgs.nixlore.dev>
References: <294140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294140#pullrequestreview-1924251746
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Often can `ldflags` help to get smaller binaries.

```bash
  ldflags = [
    "-w"
    "-s"
  ];
```
