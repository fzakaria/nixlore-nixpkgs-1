From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: add user, group, and dataDir options
Date: Wed, 23 Oct 2024 15:33:14 +0000
Message-ID: <350715.c2432641665@nixpkgs.nixlore.dev>
In-Reply-To: <350715@nixpkgs.nixlore.dev>
References: <350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350715#issuecomment-2432641665
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. The `systemd.services.<service>.serviceConfig.StateDirectory` can be set to your `dataDir`to allow configuring where to store data. See https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html
Running a service as your user account is not a good practice and should not be promoted, however, you can still override the service to achieve that.
