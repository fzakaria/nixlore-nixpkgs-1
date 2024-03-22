From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prismlauncher is using software rendering after update
Date: Fri, 22 Mar 2024 00:29:29 +0000
Message-ID: <296277.c2014102590@nixpkgs.nixlore.dev>
In-Reply-To: <296277@nixpkgs.nixlore.dev>
References: <296277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296277#issuecomment-2014102590
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Godot too, I am not sure what is wrong at this point tbh since it seems no one else is having issues seemingly

Also Godot is hilariously broken with llvmpipe lol 
![image](https://github.com/NixOS/nixpkgs/assets/45698918/612bb187-d061-490e-a319-a9f76a80d100)
![image](https://github.com/NixOS/nixpkgs/assets/45698918/c82ced95-01a7-42ce-9f9f-a26b2e68e1c6)

Should I close this as it's a broader OpenGL issue? Seems to only effect some OpenGL programs which is why I was confused, for example Spotify and Firefox are perfectly fine. Not sure why I am the only one having this issue, I also have had Steams UI be software rendering for a while but that is unrelated. Many GPU issues on NixOS seemingly compared to other dsitros
