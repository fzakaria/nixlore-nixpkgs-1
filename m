From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Thu, 19 Jun 2025 09:53:17 +0000
Message-ID: <410234.c2987472158@nixpkgs.nixlore.dev>
In-Reply-To: <410234@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#issuecomment-2987472158
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### g-golf-gtk-4-animated-paintable
```
=> ./results/g-golf-gtk-4-examples-x86_64-linux/bin/g-golf-gtk-4-animated-paintable 
Backtrace:
In ice-9/boot-9.scm:
  1755:12 11 (with-exception-handler _ _ #:unwind? _ # _)
In unknown file:
          10 (apply-smob/0 #<thunk 7f9e9cf14300>)
In ice-9/boot-9.scm:
    724:2  9 (call-with-prompt _ _ #<procedure default-prompt-handle…>)
In ice-9/eval.scm:
    619:8  8 (_ #(#(#<directory (guile-user) 7f9e9cf18c80>)))
   293:34  7 (_ #(#(#(#<directory (guile-user) 7f9e9cf18c80>) (#)) #))
In g-golf/hl-api/function.scm:
    91:22  6 (_ . _)
In unknown file:
Exception thrown while printing backtrace:
In procedure primitive-call-ip: Wrong type argument in position 1 (expecting PRIMITIVE_P): #<procedure 7f9e941056a0 (_ _ _ _ _ _ _)>

ERROR: In procedure %resolve-variable:
Unbound variable: cairo-pointer->context
```
### g-golf-gtk-4-clipboard

missing icon:

![image](https://github.com/user-attachments/assets/67aa238d-d038-4df5-808a-41085a697654)

### g-golf-gtk-4-peg-solitaire

Can't interact with? I don't know how to use it tbf

### g-golf-gtk-4-simple-paintable
```
=> ./results/g-golf-gtk-4-examples-x86_64-linux/bin/g-golf-gtk-4-simple-paintable 
Backtrace:
In ice-9/boot-9.scm:
  1755:12 11 (with-exception-handler _ _ #:unwind? _ # _)
In unknown file:
          10 (apply-smob/0 #<thunk 7fbdf7514300>)
In ice-9/boot-9.scm:
    724:2  9 (call-with-prompt _ _ #<procedure default-prompt-handle…>)
In ice-9/eval.scm:
    619:8  8 (_ #(#(#<directory (guile-user) 7fbdf7518c80>)))
   293:34  7 (_ #(#(#(#<directory (guile-user) 7fbdf7518c80>) (#)) #))
In g-golf/hl-api/function.scm:
    91:22  6 (_ . _)
In unknown file:
Exception thrown while printing backtrace:
In procedure primitive-call-ip: Wrong type argument in position 1 (expecting PRIMITIVE_P): #<procedure 7fbdee738300 (_ _ _ _ _ _ _)>

ERROR: In procedure %resolve-variable:
Unbound variable: cairo-pointer->context
```
