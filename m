From: "louseifert" <louseifert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: Browser support broken
Date: Sun, 30 Mar 2025 02:58:30 +0000
Message-ID: <393177.c2764355555@nixpkgs.nixlore.dev>
In-Reply-To: <393177@nixpkgs.nixlore.dev>
References: <393177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393177#issuecomment-2764355555
X-GitHub-Login: louseifert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not affiliated with this project in any way other then I happened upon this while looking for a bug that I submitted to add more information, and I use obs on NixOS so far it has worked very well for me. 

Is your browser installed through the Programs.browsername.enable=true; method? Or through the packages method?
also if you are just looking to display a browser page you can go to add a source, then screen sharing, in the screen sharing you can click the windows tab and select your browser window. Then you have the ability to change where your browser is pointing. (as a work around if there isn't some feature I don't know you are using.)

This works on my system, On the positive side, you can take your configuration back to this version as a work around right?  (I promise I am not being glib if it seems like it) 

 

OBS: 30.2.3
Operating System: NixOS 24.11(unstable) 
KDE Plasma Version: 6.2.5
KDE Frameworks Version: 6.8.0
Qt Version: 6.8.2
Kernel Version: 6.6.83 (64-bit)
Graphics Platform: Wayland
Processors: 24 × Intel® Xeon® CPU E5-2697 v2 @ 2.70GHz
Memory: 62.7 GiB of RAM
Graphics Processor: NVIDIA GeForce GTX 

So if there is a bug it was introduced after this version of OBS or NixOS

![Image](https://github.com/user-attachments/assets/47d8438e-4ef0-49d9-bc87-8a221dfd2a7b)
