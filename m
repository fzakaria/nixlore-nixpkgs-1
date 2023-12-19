From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Tue, 19 Dec 2023 13:15:29 +0000
Message-ID: <275384.c1862740114@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1862740114
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rolled back to my previous system update @ December 15. 
Steam works, confirming a window of `15-12-2023` - `19-12-2023` for this bug to have crept in.

> Should probably be fixed as well but it's not the main problem.
I'm not really sure what that is though, or what to do about it.

Though if there's any other info or help I can provide, please let me know;
Steam works, but I'm invested in this bug being squashed quickly, because I use an NVidia card.
The driver (headers) for NVidia cards is recompiled for each kernel update (breaking the other installed kernels w.r.t. gfx accel), and so games have a horrible frame rate on the rolled-back system snapshot.
