From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kea: High Availability issues
Date: Sat, 08 Mar 2025 11:15:45 +0000
Message-ID: <387935.c2708215300@nixpkgs.nixlore.dev>
In-Reply-To: <387935@nixpkgs.nixlore.dev>
References: <387935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387935#issuecomment-2708215300
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with kea, but can't your example be fixed with something like this?

```
"hooks-libraries": [
      {
        "library": "${pkgs.kea}/lib/kea/hooks/libdhcp_lease_cmds.so"
      },
      {
        "library": "${pkgs.kea}/lib/kea/hooks/libdhcp_ha.so",
```
