From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Sun, 14 Sep 2025 07:35:05 +0000
Message-ID: <345125.c3289311674@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-3289311674
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It works for me too (Ubuntu 24.04) 🙏 So I recap for those who may be confused:
> > > ```
> > > 1. **Right click** on the **HubApps.txt** file and click on **Save link as**
> > > 
> > > 2. save the file in **Home/.config/microsoft edge/Default**
> > > 
> > > 3. rename (i.e. remove) the **.txt** extension at the end of the file name
> > > 
> > > 4. **restart** microsoft edge
> > > ```
> > 
> > The issue still persists with the current version, and I can confirm that this fixes it. Should we patch the package if Microsoft isn't fixing it itself?
> 
> @Daholli @ulrikstrid @maeve-oake @leleuvilela @bricklou @jonhermansen
> 
> Edit: HubApps is profile level data, so not sure if we want to touch that. See: https://github.com/flathub/com.microsoft.Edge/issues/661

I _feel_ like this would be a home-manager thing to handle. But if we can solve it here then maybe we should?
