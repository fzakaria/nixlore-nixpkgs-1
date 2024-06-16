From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-podman: contaminates PATH with a fake "docker" executable; breaks docker-compose
Date: Sun, 16 Jun 2024 20:22:59 +0000
Message-ID: <293857.c2171866168@nixpkgs.nixlore.dev>
In-Reply-To: <293857@nixpkgs.nixlore.dev>
References: <293857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293857#issuecomment-2171866168
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue here, unable to run nvidia-docker
```
 ~/➤ nvidia-docker
NAME:
   docker - Update docker config with the nvidia runtime

USAGE:
   docker [global options] command [command options] [arguments...]

VERSION:
   1.15.0-rc.3

COMMANDS:
   setup    Trigger docker config to be updated
   cleanup  Trigger any updates made to docker config to be undone
   help, h  Shows a list of commands or help for one command

GLOBAL OPTIONS:
   --help, -h     show help (default: false)
   --version, -v  print the version (default: false)
```
