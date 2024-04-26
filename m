From: "Rafostar" <Rafostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Fri, 26 Apr 2024 14:51:43 +0000
Message-ID: <306548.c2079549867@nixpkgs.nixlore.dev>
In-Reply-To: <306548@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#issuecomment-2079549867
X-GitHub-Login: Rafostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works ...okay? But I have no idea why it plays media in another window

Please try to run it with `--gst-debug=clappergtkvideo:5`

Should print lines like:
```sh
0:00:03.260855584 37688      0x194b4b0 DEBUG        clappergtkvideo clapper-gtk-video.c:1005:_video_sink_changed_cb:<ClapperGtkVideo@0x19ce040> Video sink changed to: <glsinkbin0>
0:00:03.260909462 37688      0x194b4b0 DEBUG        clappergtkvideo clapper-gtk-video.c:980:_get_widget_from_video_sink: Video sink provides a widget
```
