From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtaudio_6: init at 6.0.1
Date: Fri, 26 Apr 2024 16:19:29 +0000
Message-ID: <306946.c2079700811@nixpkgs.nixlore.dev>
In-Reply-To: <306946@nixpkgs.nixlore.dev>
References: <306946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306946#issuecomment-2079700811
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also looks like bambootracker fails on darwin due to some warnings-as-errors:
```
In file included from instrument/instruments_manager.cpp:35:
./utils.hpp:96:26: error: 'result_of<(lambda at instrument/instruments_manager.cpp:733:2) &&(std::shared_ptr<AbstractInstrument>)>' is deprecated [-Werror,-Wdeprecated-declarations
```
