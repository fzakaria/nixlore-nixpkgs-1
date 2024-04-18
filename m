From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: am2rlauncher: Fails to open up any .zip file
Date: Thu, 18 Apr 2024 20:34:43 +0000
Message-ID: <304963.c2065274501@nixpkgs.nixlore.dev>
In-Reply-To: <304963@nixpkgs.nixlore.dev>
References: <304963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304963#issuecomment-2065274501
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm having trouble sending the image (network problems), so I'll copy the text from them. They are two dialog boxes with the caption of "GTK"
```
Unhandled Exception has occured in your Application.
*****Stack Trace*****

System.Reflection.TargetInvocationException: Exception has been thrown by the target of an invocation.
---> System.UriFormatException: Invalid URI: The URI is empty.
  at System.Uri.CreateThis(String uri, Boolean dontEscape, UriKind uriKind , uriCreationOptions& creationOptions)
  at System.Uri..ctor(String uriString)
  at Eto.GtkSharp.Forms.Controls.WebViewHandler.get_URL()
  at
Eto.GtkSharp.Forms.Controls.WebViewHandler.WebViewHandler_LoadChanged(Object o, SignalArgs args)
  --- End of inner exception stack trace ---
  at System.RuntimeMethodHandle.InvokeMethod(Object target, Span`1& arguments, Signature sig, Boolean constructor, Boolean wrapExceptions)
  at System.Reflection.RuntimeMethodInfo.Invoke(Object obj, BindingFlags invokeAttr, Binder binder, Object[] parameters, CultureInfo culture)   at System.Delegate.DynamicInvokeImpl(Object[] args)   at System.Delegate.DynamicInvoke(Object[] args)
  at GLib.Signal.ClosureInvokedCB(Object o, ClosureInvokedArgs args)
  at GLib.SignalClosure.MarshalCallback(IntPtr raw_closure, IntPtr return_val, UInt32 n_param_vals, IntPtr param_values, IntPtr invocation_hint, IntPtr marshal_data)
```
(There might be spelling errors, I copied by hand)
Both dialog boxes have identical text.
