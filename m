From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 01 Dec 2024 06:48:48 +0000
Message-ID: <350069.c2509601737@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2509601737
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `(lib.optionals cudaSupport "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}")` into the package lets me finally get nvenc working! Though I did have to not use the server (I think some options changed and it oddly was giving me trouble with getting the apps to stream. Setting the codec to auto in the app made it finally start streaming my apps to the headset!
Will need to play with the config option to figure out why it wasn't working later on tomorrow 🤔 
![image](https://github.com/user-attachments/assets/5528f872-3c21-4638-876b-a535ca4dacf2)
