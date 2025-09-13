From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Sat, 13 Sep 2025 03:36:25 +0000
Message-ID: <345125.c3287477821@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-3287477821
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It works for me too (Ubuntu 24.04) 🙏 So I recap for those who may be confused:
> > ```
> > 1. **Right click** on the **HubApps.txt** file and click on **Save link as**
> > 
> > 2. save the file in **Home/.config/microsoft edge/Default**
> > 
> > 3. rename (i.e. remove) the **.txt** extension at the end of the file name
> > 
> > 4. **restart** microsoft edge
> > ```
> 
> The issue still persists with the current version, and I can confirm that this fixes it. Should we patch the package if Microsoft isn't fixing it itself?

@Daholli @ulrikstrid @maeve-oake @leleuvilela @bricklou @jonhermansen

Edit: HubApps is profile level data, so not sure if we want to touch that. See: https://github.com/flathub/com.microsoft.Edge/issues/661
