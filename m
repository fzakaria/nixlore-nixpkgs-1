From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: add ozone platform hint for wayland
Date: Wed, 16 Oct 2024 12:16:00 +0000
Message-ID: <335867.c2416655091@nixpkgs.nixlore.dev>
In-Reply-To: <335867@nixpkgs.nixlore.dev>
References: <335867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335867#issuecomment-2416655091
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a Hyprland problem then, running on XWayland somehow is buggy and does not work sometimes.

Same thing happened with https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2391797898. So CC @fufexan, could you take a look?

```
❯  hyprctl version -j
{
    "branch": "",
    "commit": "6ae89940c761d4ed4317df0af29e8df41d472091",
    "dirty": false,
    "commit_message": "",
    "commit_date": "2024-10-09",
    "tag": "",
    "commits": "5323",
    "buildAquamarine": "0.4.2",
    "flags": []
}

```
