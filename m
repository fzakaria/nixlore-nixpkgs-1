From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter notebook package is broken and service does not work
Date: Wed, 11 Dec 2024 15:13:43 +0000
Message-ID: <355046.c2536276569@nixpkgs.nixlore.dev>
In-Reply-To: <355046@nixpkgs.nixlore.dev>
References: <355046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355046#issuecomment-2536276569
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to leave my other findings here.

In order to use the password set the command to 
```
    command = "jupyter notebook --NotebookApp.password='pasword'";
```

Password can be generated with
```
>>> from jupyter_server.auth import passwd;
>>> print(passwd("test"))
```
