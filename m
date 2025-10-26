From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings/layout is re-ordered when building which causes the frontend to behave different than expected.
Date: Sun, 26 Oct 2025 01:53:50 +0000
Message-ID: <321803.c3447930879@nixpkgs.nixlore.dev>
In-Reply-To: <321803@nixpkgs.nixlore.dev>
References: <321803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321803#issuecomment-3447930879
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried your solution @bahmrockk, but that doesn't work really.
When I use the list way (what you suggested) my yaml looks like that:
```
layout:
- Links:
    columns: 2
    header: false
    style: row
- Netzwerk:
  - nestedHalbeBreite10:
      columns: 2
      header: false
      style: row
```
And homepage doesn't display the nested groups correkt (ignoring the layout).
When I use the layout without list, it ts randomized but the `-` in the yaml are missing and the nested groups lokks good.
I think at the time you had the problem, this feature didn't exist. Do you have any hints how to solve this?
