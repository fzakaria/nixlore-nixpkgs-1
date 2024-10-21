From: "danieru-desu" <danieru-desu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Mon, 21 Oct 2024 12:00:01 +0000
Message-ID: <342082.c2426471277@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2426471277
X-GitHub-Login: danieru-desu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this is related, but whenever I type in the password immediately after the prompt comes up it says the password is wrong.
> 
> I have to wait a couple of seconds before I type in my decryption password.
> 
> I presume it is because something is wrong, and the prompt needs some time to catch up before it can accept keyboard inputs.

i would assume it takes time to initialize a keyboard in initrd. though, i thought it was hardware-related in my case, as i use custom keyboards
