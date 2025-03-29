From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 29 Mar 2025 15:26:55 +0000
Message-ID: <368427.c2763513958@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2763513958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samfundev -- I built this on my machine to play around, and I have a usability issue that I'd like to help improve. (`System.ComponentModel.Win32Exception (13): An error occurred trying to start process '/nix/store/vvgvlwl03b8j7nwgk4m4mc14sfn2mjwq-grayjay-5/lib/grayjay/FUTO.Updater.Client' with working directory '/nix/store/vvgvlwl03b8j7nwgk4m4mc14sfn2mjwq-grayjay-5/lib/grayjay'. Permission denied` after adding some sources and restarting the application).

Would you consider opening up issues on your nixpkgs fork so we can talk through it there? I don't want to pollute this PR since the package builds and starts just fine on my system.
