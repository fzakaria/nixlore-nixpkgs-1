From: "HPRIOR" <HPRIOR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: webcam redirection unavailable for zoom
Date: Sun, 09 Jun 2024 12:39:44 +0000
Message-ID: <318504.c2156517664@nixpkgs.nixlore.dev>
In-Reply-To: <318504@nixpkgs.nixlore.dev>
References: <318504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318504#issuecomment-2156517664
X-GitHub-Login: HPRIOR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also looked briefly at [this troubleshooting section](https://docs.citrix.com/en-us/citrix-workspace-app-for-linux/troubleshooting.html#webcam) for citrix. `v4l2-ctl --list-devices` shows only one device, so the suggested issue with ubuntu should not apply (you can only use one webcam, and sometimes the default is not a usb webcam). I have also manually set the webcam number in the `wfclient.ini` file. 

I can also select the webcam as the microphone device in the audio settings of zoom. But the only available video option is `Citrix HDX Web Camera`.
