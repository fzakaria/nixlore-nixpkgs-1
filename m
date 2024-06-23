From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: build new yazi-cli tool
Date: Sun, 23 Jun 2024 10:33:48 +0000
Message-ID: <321937.c2184937050@nixpkgs.nixlore.dev>
In-Reply-To: <321937@nixpkgs.nixlore.dev>
References: <321937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321937#issuecomment-2184937050
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the tool a little bit following the yazi [DDS docs](https://yazi-rs.github.io/docs/dds/#cli) page and it seems to work.

## Testing steps
- Open yazi and enter a subshell
- Find out the instance ID using `echo $YAZI_ID`. You can exit the yazi subshell, now.
- In another shell, invoke a command to the instance using the cli. For example, to change the directory:
```
./result/bin/ya pub "1719138555289021" dds-cd --str "/tmp"
```
- Back in the yazi instance, you'll notice that the working directory has changed
