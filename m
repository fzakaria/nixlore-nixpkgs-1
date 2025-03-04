From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: don't wrap inside libexec
Date: Tue, 04 Mar 2025 16:23:28 +0000
Message-ID: <386808.c2698228872@nixpkgs.nixlore.dev>
In-Reply-To: <386808@nixpkgs.nixlore.dev>
References: <386808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386808#issuecomment-2698228872
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure what `chrome-crashpad-handler`, or `chrome-sandbox` do in Electron, but AFAIK on Chromium they manage crash reports. 

That's why I am hesitant to merge. I wish we could get some information from @networkException @emilylange (Chromium maintainers), as it could cause other issues.
