From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] newelle: init at 0.9.7
Date: Fri, 06 Jun 2025 11:54:09 +0000
Message-ID: <409626.c2949019075@nixpkgs.nixlore.dev>
In-Reply-To: <409626@nixpkgs.nixlore.dev>
References: <409626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409626#issuecomment-2949019075
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it wants to do some disgusting jobs before launching

```
=> ./results/newelle-x86_64-linux/bin/newelle 
/home/aleksana/.config/Newelle/pip /home/aleksana/.config/Newelle/models
Downloading pip...
bash: line 1: wget: command not found
Error installing pip-install-test Command '['bash', '-c', 'cd /home/aleksana/.config/Newelle && wget https://bootstrap.pypa.io/get-pip.py && python get-pip.py']' returned non-zero exit status 127.
Exception in thread Thread-4 (get_models_infomation):
Traceback (most recent call last):
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
    self.run()
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/threading.py", line 1012, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/haym0mr7mscfrxybrs5s2m0gbw3hpmdl-newelle-0.9.7/share/newelle/newelle/handlers/llm/gpt4all_handler.py", line 54, in get_models_infomation
    from gpt4all import GPT4All
ModuleNotFoundError: No module named 'gpt4all'
Downloading pip...
bash: line 1: wget: command not found
Error installing wordllama Command '['bash', '-c', 'cd /home/aleksana/.config/Newelle && wget https://bootstrap.pypa.io/get-pip.py && python get-pip.py']' returned non-zero exit status 127.
Exception in thread Thread-13 (get_models_infomation):
Traceback (most recent call last):
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/threading.py", line 1075, in _bootstrap_inner
    self.run()
  File "/nix/store/8w718rm43x7z73xhw9d6vh8s4snrq67h-python3-3.12.10/lib/python3.12/threading.py", line 1012, in run
    self._target(*self._args, **self._kwargs)
  File "/nix/store/haym0mr7mscfrxybrs5s2m0gbw3hpmdl-newelle-0.9.7/share/newelle/newelle/handlers/llm/gpt4all_handler.py", line 54, in get_models_infomation
    from gpt4all import GPT4All
ModuleNotFoundError: No module named 'gpt4all'
Downloading pip...
bash: line 1: wget: command not found
Error installing tiktoken faiss-cpu llama-index-core llama-index-readers-file llama-index-vector-stores-faiss Command '['bash', '-c', 'cd /home/aleksana/.config/Newelle && wget https://bootstrap.pypa.io/get-pip.py && python get-pip.py']' returned non-zero exit status 127.

```
