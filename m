From: "bkp5190" <bkp5190@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: 17.2.0 -> 17.6.0
Date: Sun, 08 Dec 2024 19:34:20 +0000
Message-ID: <356040.c2526345245@nixpkgs.nixlore.dev>
In-Reply-To: <356040@nixpkgs.nixlore.dev>
References: <356040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356040#issuecomment-2526345245
X-GitHub-Login: bkp5190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bkp5190 : Some strange test fails:
> 
> 
> 
> ```
> 
>        >              Error Trace:    /build/source/helpers/homedir/homedir_test.go:44
> 
>        >                                                       /build/source/helpers/homedir/homedir_test.go:82
> 
>        >               Error:          Target error should be in err chain:
> 
>        >                                   expected: "homedir variable is not set"
> 
>        >                                in chain:
> 
>        >              Test:           TestFix/HOME_variable_is_not_set_and_homedir_value_is_empty
> 
>        > FAIL
> 
>        > FAIL gitlab.com/gitlab-org/gitlab-runner/helpers/homedir     0.005s
> 
>        > FAIL
> 
>        For full logs, run 'nix-store -l /nix/store/yg45yixbwa94mql6n0jxvvyrgzk9n13d-gitlab-runner-17.6.0.drv'.
> 
>  ```
> 
>  
> 
>  on linux x86... do these passthru test work on your machine?
> 
>  

Yes they do, the other run is attached from linux x86
