From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc: wrong PYTHONPATH
Date: Mon, 14 Oct 2024 06:15:22 +0000
Message-ID: <348354.c2410111084@nixpkgs.nixlore.dev>
In-Reply-To: <348354@nixpkgs.nixlore.dev>
References: <348354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348354#issuecomment-2410111084
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explanation: python3.pkgs.bcc != bcc. The first one acts as a python module that will set the python path correctly whereas the later is more like a python application that doesn't pollute PYTHONPATH in case you want to mix it into a python project.
