From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Django 3 End-of-life
Date: Mon, 25 Mar 2024 17:53:45 +0000
Message-ID: <262907.c2018578833@nixpkgs.nixlore.dev>
In-Reply-To: <262907@nixpkgs.nixlore.dev>
References: <262907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262907#issuecomment-2018578833
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also we seem to have two new consumers, since this issue was opened.
> 
>     * [ ]  seahub (@greizgh, @schmittlauch)
Thanks for the heads up. Upstream has updated to django4 but also dropped support for postgresql, which is the only db supported by the module :upside_down_face:. I don't have much bandwidth and am not sure about the future course of action for seafile module.
