From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add lv2 path env var
Date: Thu, 03 Oct 2024 23:13:58 +0000
Message-ID: <346137.c2392493251@nixpkgs.nixlore.dev>
In-Reply-To: <346137@nixpkgs.nixlore.dev>
References: <346137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346137#issuecomment-2392493251
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does your change make plugins appear that were missing before?

Yes. I installed "geonkick" in Nixos, but Ardour was not able to find it. With this patch - setting of the LV2_PATH - Ardour is able to find it.

> Seems like a library called Lilv is used to scan for LV2 plugins in Ardour:
>  https://github.com/Ardour/ardour/blob/33806a273504888d513b44ec596904fbfd59e50b/libs/ardour/lv2_plugin.cc#L3793

I will look into this, thanks for the pointer!
